#!/usr/bin/perl -w


use strict;
use sigtrap;
use warnings;
#use HTTP::CookieJar;
use HTTP::Tiny;


sub FetchWebPage( $ );
sub HandleHTTPFailure( $$$ );


FetchWebPage( "https://www.usms.org/comp/meets/toptenlocalind.php?Year=2026&CourseID=1&ZoneID=&LMSCID=38&Club=" );

#FetchWebPage( "https://amazon.com");






# FetchWebPage - 
#
# PASSED:
#	$linkToWebPage - the URL to the page to fetch
#
# RETURNED:
#	n/a
#
# NOTES:
#

sub FetchWebPage( $ ) {
	my( $linkToWebPage ) = @_;


#	my $cookieJar = HTTP::CookieJar->new;

	my %attributes = (
		agent => 'Mozilla/5.0',
		allow_credentialed_redirects => 1
	);

	my $tinyHttp = HTTP::Tiny->new( %attributes );
	
	my $cookie = 'appgw_azwaf_jsclearance=' .
		"coN2HqghLLxkkT8d3Gg+4l95e1Bh0TSKncHd7uCojUUs/PNrgCi+VKD/g3yUifmq6bglWvKrrP7EkcFixIUoftgVXc2vXWYfRyVfOA1gK8VD9Hmelbf2OzIDG7e8WeeDSx5PII2tEXKVUCNNwUZOTM2EtOt3uvH9VdgRhOYD/1PADzUFPZ0RpVmdBQeTzgCgX1Fu/0IoVGk5GOZu4FoQDpjP0sUmgk2ITZYVeOZrgk0IfLEjPMlHeAo4/94GfIhMZURE2KSHmh9OicoRDtdtZwtJPpB6mb+paAn4K1okelufNjejQh41UaPXQ6/XzNGu6/cb75mkP9sXMB+kC0IhC9JSop3rcaldqHgsjSFKKMDHnu78AjrlA+fIZ6ifvSmUdPysdp/P4eI7hTqeMSBBA5gRBbVEJ/xLtJwktfzJcgEaIWs88JZDyBBfaBOgBYa43e21YAYa1LPuOxIEVnLmVlPDAQFnjkOlb2nI4R9xLdsNUDbgAiwk09kYGIuoyIl+QbNdTQPv3w==";


# old: 		'coN2HqghLLxkkT8d3Gg+4l95e1Bh0TSKncHd7uCojUU1DSkcLvXBMnI29SRoKX/tSiI5c5YPM0jPPc2pb4x435oi8tis5IPAryeE4kmxHGUXcF1ZWQcuhUSasKnCJ606ZG7V/LzXl2GGmKdhNG+wxrlKmKCwvlGbApOoV/X9V3z2Kt0woD/feYxb6Lqyxv5nB2IsZVN2Z5vmqnuuINTqRd6QOw1SskfJdz6Xctc2IirBz7CNhhRYUf0s9SxjQRWX3syj2PPUvFSInvY7izCd4HUB27SQ6DlS7sAPhkCbpznY3SIb0sI5MXDjrrgosEFu3oPPBSwbxTeJjcIlIwE+rpuZS+h20IzXiO9mec3TrGOiXPXMLM+dHPZzBzNUoxQSV+UP1o8PIYwoR8PFnfDo2un2xNcWqVPsnm6mVOL5zVseTZb61LKniaLC2Y8Eb4vymHsPXuig3MGrvGg9/jz1af7zr9W/2VjEOIbm309UHqvZY4XEo1oSZTy+ghBOccMs9OLMDbtZnw==';

	#$cookie = "bob=junk";
	
	
	
	
	print "Fetch '$linkToWebPage'\n";
	my $httpResponseRef = $tinyHttp->get( $linkToWebPage,
	    {
        headers => {
            'Cookie' => $cookie,
        	}
    	} );
	if( !$httpResponseRef->{success} ) {
		# failure - display message and give up on this
		print "FAILURE!\n";
		HandleHTTPFailure( $linkToWebPage, $httpResponseRef, 
			"From FetchWebPage() #1" );
	} else {
		print "SUCCESS!\n";
		print "status: $httpResponseRef->{status}\n";
		print "reason: $httpResponseRef->{reason}\n";
		my $content = $httpResponseRef->{content};
		print "Length of content: " . length( $content ) . "\n";
	}
	
	
	return;
		
} # end of FetchWebPage()


# 		HandleHTTPFailure( $linkToResults, $org, $course, $httpResponse ) 
# HandleHTTPFailure - print out an error message after an HTTP error
#
# PASSED:
#	$linkToResults -
#	$httpResponse -
#	$extraNote -
#
#
sub HandleHTTPFailure( $$$ ) {
	my ($linkToResults, $httpResponse, $extraNote ) = @_;
	if( !defined $extraNote ) {
		$extraNote = "";
	} else {
		$extraNote = "\n    ($extraNote)";
	}
	my $success = $httpResponse->{"success"};
	$success = "(undefined)" if( !defined( $success ) );
	my $content=$httpResponse->{"content"};
	$content =~ s/\s+$//;
	my $status = $httpResponse->{"status"};
	
	#my $stackTraceAsString = PMSUtil::GetStackTrace();
	my $lengthOfContent = 8;
	print( "\nHandleHTTPFailure(): HTTP Request to '$linkToResults'\n" .
		"    failed. httpResponse->{success}='$success', " .
		"httpResponse->{status}='$status',\n" .
		"    httpResponse->{reason}='$httpResponse->{reason}', " .
		"First $lengthOfContent chars of httpResponse->{content}='" . 
			substr( $content, 0, $lengthOfContent ) . "'\n" .
		"    httpResponse->{url}='$httpResponse->{url}'$extraNote'\n" );

	#print( "HandleHTTPFailure() Stack trace: $stackTraceAsString\n" );

} # end of HandleHTTPFailure()
