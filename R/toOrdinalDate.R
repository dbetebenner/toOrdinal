`toOrdinalDate` <-
function(
    date=NULL,
	language="English") {

	# sapply over NULL returns an empty list, so supply today's date here
	if (is.null(date)) date <- as.character(Sys.Date())

	return(sapply(date, toOrdinalDate_INTERNAL, language, USE.NAMES=FALSE))

} ### END toOrdinalDate
