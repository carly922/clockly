extends Label3D

var config = ConfigFile.new()
const MONTHSTEXT = ["" , "January" , "February" , "March" , "April" , "May" , "June" , "July" , "August" , "September" , "October" , "November" , "December"]
const WEEKDAYS = ["Sunday" , "Monday" , "Tuesday" , "Wednesday", "Thursday" , "Friday", "Saturday"]


var fulltime
var year
var day
var day_string
var weekday
var weekday_string
var month
var month_string
var hour
var display_hour # later functionality: if set to 12hr clock, modulus 12
var minute
var display_minute
var second
var display_second

var date
var separator
var dateString

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var load_config = config.load("user://settings.ini")
	
	if load_config != OK:
		print("FAILED")
		return
		
	
	
func settings_configuration() -> String:
	var date_format_index = config.get_value("Settings", "date_format", 0)
	var year_toggle = config.get_value("Settings", "toggle_year", true)
	var separator_index = config.get_value("Settings", "separator_format", 0)
	
	match separator_index:
		0:
			separator = "/"
		1:
			separator = "-"
		2:
			separator = "."
			
	match date_format_index:
		## MM-DD
		0: date = (str(month) + str(separator) + str(day))
		## DD-MM
		1: date = (str(day) + str(separator) + str(month))
		## DM Written
		2: date = (str(day) + " " + month_string)
		## MD Written
		3: date = (month_string + " " + day_string)
	
	return date

# Called every second
func _on_timer_timeout() -> void:
	fulltime = Time.get_datetime_dict_from_system()
	year = fulltime["year"]
	day = fulltime["day"]
	weekday = fulltime["weekday"]
	month = fulltime["month"]
	hour = fulltime["hour"]
	minute = fulltime["minute"]
	second = fulltime["second"]
	

	_date_format()
	dateString = settings_configuration()
	
	text = (str(dateString))
	#text = (weekday_string + ", " + month_string + " " + day_string + ", " + str(year) + "\n" + str(hour) + ":" + display_minute + ":" + display_second)
	

func _date_format() -> void:
	#converts weekday to string
	weekday_string = WEEKDAYS[weekday]
	#converts month to string
	month_string = MONTHSTEXT[month] if (month >= 1 and month <= 12) else "Unknown"
	
	##zero padding for minutes and seconds
	if(minute < 10):
		display_minute = "0" + str(minute)
	else:
		display_minute = str(minute)
	
	if(second < 10):
		display_second = "0" + str(second)
	else:
		display_second = str(second)
	
	#ordinal suffixes
	if(day == 1 || (day % 10 == 1 && day > 19)):
		day_string = (str(day) + "st")
	if(day == 2 || (day % 10 == 2 && day > 19)):
		day_string = (str(day) + "nd")
	if(day == 3 || (day % 10 == 3 && day > 19)):
		day_string = (str(day) + "rd")
	if(day % 10 == 4 || day % 10 == 5 || day % 10 == 6 || day % 10 == 7 || day % 10 == 8 || day % 10 == 9 || day % 10 == 0 || (day >= 11 && day <= 19)):
		day_string = (str(day) + "th")
		
