# %%
# Exercise 01: API Call
# Import library
import requests


# Build API call URL for Uni Battelle A
url = "https://api.open-meteo.com/v1/forecast?latitude=46.2022&longitude=6.1457&current=temperature_2m,wind_speed_10m"

# Catch and load response
response  = requests.get(url)
data = response.json()

# Print current temperature and windspeed at Battelle A
print("The current temperature and windspeed at Battelle A "
      f"are {data['current']['temperature_2m']} degree celsius and {data['current']['wind_speed_10m']} kph, respectively")

# %%
# Exercise 2: Get information of place from list of places

# Define dictionary with all available places and their coordinates (lowercase for matching)
cities = {'geneva': ('46.2017559','6.1466014'),
          'zurich': ('47.3744489','8.5410422'),
          'sao paulo': ('-23.5506507','-46.6333824'),
          'rio de janeiro': ('-22.9110137','-43.2093727'),
          'joao pessoa': ('-7.1215981','-34.882028'),
          'lisbon': ('38.7077507','-9.1365919')}

# Make function to get data for selected city
def GetWeather (city):
    # Import library
    import requests

    # Get longitude and latitude of selected city
    lat = cities[city][0]
    lon = cities[city][1]
    
    # Define url
    url = f"https://api.open-meteo.com/v1/forecast?latitude={lat}&longitude={lon}&current=temperature_2m,wind_speed_10m"

    # Catch and load response
    response  = requests.get(url)
    data = response.json()
    
    # Print current temperature and windspeed at city
    print(f"The current temperature and windspeed in {city.title()} "
      f"are {data['current']['temperature_2m']} degree celsius and {data['current']['wind_speed_10m']} kph, respectively")


# Call function to show input box
def ShowInterface():
    # Code to take input and return output through a textbox
    import tkinter as tk

    # Define function to check if input is in list
    def submit():
        city = entry.get()
        
        # Check if in cities, if yes call API else show please try again
        if city in cities:
            GetWeather(city)
            root.destroy()
        else:
            status.config(text="Invalid city. Please try again.")

    # Create window
    root = tk.Tk()
    root.title("Select City") # Set title

    # Show question and city names
    city_names = ", ".join(city.title() for city in cities)
    tk.Label(root, text=f"Available: {city_names}").pack(padx=10, pady=5)
    # Create input text box
    entry = tk.Entry(root)
    entry.pack(padx=10, pady=5)

    # Create submit button and link to submit function
    tk.Button(root, text="Confirm", command=submit).pack(pady=5)

    # Set status ready to be filled in if input is wrong
    status = tk.Label(root, text="", fg="red")
    status.pack(pady=5)

    root.mainloop()
    
# Run interface
ShowInterface()


# %% Exercise 03: Show forecast

# Redefine cities with 2 more cities
cities = {'geneva': ('46.2017559','6.1466014'),
          'zurich': ('47.3744489','8.5410422'),
          'sao paulo': ('-23.5506507','-46.6333824'),
          'rio de janeiro': ('-22.9110137','-43.2093727'),
          'joao pessoa': ('-7.1215981','-34.882028'),
          'lisbon': ('38.7077507','-9.1365919'),
          'rotterdam': ('51.9244424','4.47775'),
          'arnhem': ('51.984257','5.9108573')}

# Make new GetWeather function that shows forecast
def GetForecast (city):
    # Import library
    import requests
    
    # Transform input into lowercase and clear whitespaces around
    city = city.lower().strip()
    # Get longitude and latitude of selected city
    lat = cities[city][0]
    lon = cities[city][1]
    
    # Define url
    url = f"https://api.open-meteo.com/v1/forecast?latitude={lat}&longitude={lon}&daily=temperature_2m_max,temperature_2m_min&timezone=auto&forecast_days=14"

    # Catch and load response
    response  = requests.get(url)
    data = response.json()
    
    # Organise data
    dates = data['daily']['time']
    max_temps = data['daily']['temperature_2m_max']
    min_temps = data['daily']['temperature_2m_min']
    
    # Display the 14-day forecast day by day
    print(f"14-day temperature forecast for {city.title()}:")
    for i in range(len(dates)):
        print(f"  {dates[i]}: Max {max_temps[i]}°C | Min {min_temps[i]}°C")
    
    # Compute and print min, max, and average maximum temperature
    highest = max(max_temps)
    lowest = min(min_temps)
    avg_max = sum(max_temps) / len(max_temps)
    
    # Print
    print(f"\nOver these 14 days, the maximum temperature will be {highest}°C, "
          f"the minimum temperature will be {lowest}°C, "
          f"and the average maximum temperature will be {avg_max:.1f}°C.")

# Just so that this block of code will run when ran individually we will redefine ShowInterface, updated with GetForecast()
def ShowInterfaceForecast():
    # Code to take input and return output through a textbox
    import tkinter as tk

    # Define function to check if input is in list
    def submit():
        # Get city and lower and strip of white spaces
        city = entry.get().strip().lower()

        # Check if in cities, if yes call API else show please try again
        if city in cities:
            GetForecast(city)
            root.destroy()
        else:
            status.config(text="Invalid city. Please try again.")

    # Create window
    root = tk.Tk()
    root.title("Select City") # Set title

    # Show question and city names
    city_names = ", ".join(city.title() for city in cities)
    tk.Label(root, text=f"Available: {city_names}").pack(padx=10, pady=5)
    # Create input text box
    entry = tk.Entry(root)
    entry.pack(padx=10, pady=5)

    # Create submit button and link to submit function
    tk.Button(root, text="Confirm", command=submit).pack(pady=5)

    # Set status ready to be filled in if input is wrong
    status = tk.Label(root, text="", fg="red")
    status.pack(pady=5)

    root.mainloop()
    
# Run interface
ShowInterfaceForecast()


# %% Exercise 04: Compare weather in two locations

# Define helper function to save first location
def GetLocationWeather(lat, lon):
    import requests
    url = f"https://api.open-meteo.com/v1/forecast?latitude={lat}&longitude={lon}&current=temperature_2m,relative_humidity_2m,wind_speed_10m&timezone=auto"
    
    # Catch and load response
    response  = requests.get(url)
    data = response.json()
    data = data['current']
    
    temp = data['temperature_2m']
    wind = data['wind_speed_10m']
    humidity = data['relative_humidity_2m']
    return {'temp': temp, 'wind': wind, 'humidity': humidity}

# Define comparing function
def CompareWeather(loc1, loc2):
    # Get data of both locations
    w1 = GetLocationWeather(loc1[0], loc1[1])
    w2 = GetLocationWeather(loc2[0], loc2[1])
    
    # Show weather at both locations:
    print(f"Location 1 {loc1}: {w1['temp']}°C, Wind {w1['wind']} km/h, Humidity {w1['humidity']}%")
    print(f"Location 2 {loc2}: {w2['temp']}°C, Wind {w2['wind']} km/h, Humidity {w2['humidity']}%\n")
    
    # Print whichever is warmer/windier/more humid
    warmer = "Location 1" if w1['temp'] > w2['temp'] else ("Location 2" if w2['temp'] > w1['temp'] else "Neither (tie)")
    windier = "Location 1" if w1['wind'] > w2['wind'] else ("Location 2" if w2['wind'] > w1['wind'] else "Neither (tie)")
    more_humid = "Location 1" if w1['humidity'] > w2['humidity'] else ("Location 2" if w2['humidity'] > w1['humidity'] else "Neither (tie)")
    print(f"Warmer: {warmer}")
    print(f"Windier: {windier}")
    print(f"Highest humidity: {more_humid}")

# Make new interface to take 2 inputs (AI generated)
def ShowInterfaceCompare():
    # Code to take two coordinate inputs and return output through a textbox
    import tkinter as tk

    # Define helper function to check if input is valid (lat, lon)
    def parse_coords(text):
        # Split input at the comma
        parts = text.split(",")
        if len(parts) != 2:
            return None
        # Try converting both parts into floats
        try:
            lat, lon = float(parts[0].strip()), float(parts[1].strip())
        except ValueError:
            return None
        # Check if coordinates are within valid ranges
        if not (-90 <= lat <= 90 and -180 <= lon <= 180):
            return None
        return (lat, lon)

    # Define function to check if both inputs are valid
    def submit():
        # Get and parse both locations
        loc1 = parse_coords(entry1.get())
        loc2 = parse_coords(entry2.get())

        # Check if both are valid, if yes close window and call API else show please try again
        if loc1 and loc2:
            root.destroy()
            CompareWeather(loc1, loc2)
        else:
            status.config(text="Invalid input. Use 'lat, lon' within [-90, 90] and [-180, 180].")

    # Create window
    root = tk.Tk()
    root.title("Compare Two Locations") # Set title

    # Show prompt and create input text box for location 1
    tk.Label(root, text="Location 1 (lat, lon):").pack(padx=10, pady=2)
    entry1 = tk.Entry(root)
    entry1.pack(padx=10, pady=5)

    # Show prompt and create input text box for location 2
    tk.Label(root, text="Location 2 (lat, lon):").pack(padx=10, pady=2)
    entry2 = tk.Entry(root)
    entry2.pack(padx=10, pady=5)

    # Create submit button and link to submit function
    tk.Button(root, text="Confirm", command=submit).pack(pady=5)

    # Set status ready to be filled in if input is wrong
    status = tk.Label(root, text="", fg="red")
    status.pack(pady=5)

    root.mainloop()

# Run interface
ShowInterfaceCompare()
