<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1" %>
<%@ page import="java.sql.*, java.text.SimpleDateFormat, java.util.Date, java.util.Calendar, java.text.ParseException, java.util.ArrayList" %>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="app.css">
<style>
table, th, td {
  border: 1px solid black;
  border-collapse: collapse;
   margin: 20px 2px;
}
th{
	background-color: #D9D9D9;
}
th, td {
  padding: 15px;
}
button {
  background-color: white;
  color: black;
  border: 2px solid #555555;
}

button:hover {
  background-color: #555555;
  color: white;
}
</style>
<meta charset="ISO-8859-1">
<title>List of Trains</title>
<script type="text/javascript">
        function preventBack() { window.history.forward(); }
        setTimeout("preventBack()", 0);
        window.onunload = function () { null };
    </script>
</head>
<style>
.middle {
	position: absolute;
	left: 22%;
}
</style>
<body>
	<div>
		<%
		String origin = request.getParameter("origin");
		String dest = request.getParameter("dest");
		String type = request.getParameter("type");
		String date = request.getParameter("selDate");
		String discount = request.getParameter("discount");
		String class_type = request.getParameter("class_type");
		String username = request.getParameter("username");
		
		if (origin == null || dest == null || type == null || date == null) {
			out.println("Please provide all required parameters.");
			return;
		}

		// Handle potential null date
		if (date == null || date.isEmpty()) {
		    date = new SimpleDateFormat("MM/dd/yyyy").format(new Date());
		}
		
		Date dateF = new SimpleDateFormat("MM/dd/yyyy").parse(date);
		SimpleDateFormat formatter = new SimpleDateFormat("yyyy-MM-dd");
		String travelDate = formatter.format(dateF);
		Calendar c = Calendar.getInstance();
		try {
			c.setTime(formatter.parse(travelDate));
		} catch (ParseException e) {
			e.printStackTrace();
		}
		c.add(Calendar.DAY_OF_MONTH, 1);
		travelDate += " 00:00:00";
		type = type + "_fare";
		String travelPlus = formatter.format(c.getTime()) + " 00:00:00";
		
		String trainId = null;
		String transitLine = null;
		String arrivalTime = null;
		String departureTime = null;
		String routeId = null;
		ArrayList<String> origin_station_train_schedule = new ArrayList<String>();
		ArrayList<String> destination_station_train_schedule = new ArrayList<String>();
		ArrayList<String> one_way_fare = new ArrayList<String>();
		ArrayList<String> two_way_fare = new ArrayList<String>();
		ArrayList<String> weekly_fare = new ArrayList<String>();
		ArrayList<String> monthly_fare = new ArrayList<String>();
		ArrayList<String> number_of_stops = new ArrayList<String>();
		ArrayList<String> dest_arrival_time = new ArrayList<String>();
		ArrayList<ArrayList<String>> listStops = new ArrayList<ArrayList<String>>();
		
		if (origin.equals(dest)) {
			out.println("Origin and Destination stations cannot be the same!");
			return;
		}
		
		String originStation = null;
		String destStation = null;
		ResultSet available_trains = null;
		int count_available = 0;
		
		try {
			Connection conn = new com.railwaysystem.pkg.ApplicationDB().getConnection();
			Statement st=conn.createStatement();
			
			PreparedStatement stmt = conn.prepareStatement("SELECT * FROM Station where stationId = ?");
			stmt.setInt(1, Integer.parseInt(origin));
			ResultSet stations = stmt.executeQuery();
			while (stations.next()) {
				originStation = stations.getString("stationName");
			}
			
			stmt.setInt(1, Integer.parseInt(dest));
			stations = stmt.executeQuery();
			while (stations.next()) {
				destStation = stations.getString("stationName");
			}
			
			PreparedStatement tableTrain = conn.prepareStatement(
					"select trainId, transit_line_name, station_arrival_time, station_departure_time, t.routeId, one_way_fare, two_way_fare, weekly_fare, monthly_fare, number_of_stops, r.stationId_origin, r.stationId_destination from Train_Schedule t, Route r where stationId = ? and t.routeId = r.routeId and t.trainId in (select trainId from Train_Schedule where stationId = ? and t.station_arrival_time < station_arrival_time and station_arrival_time >= ? and station_arrival_time < ? and t.routeId = routeId) and station_arrival_time in (select station_arrival_time from Train_Schedule where station_arrival_time >= ? and station_arrival_time < ? and t.routeId = routeId and t.trainId = trainId)");
			
			tableTrain.setInt(1, Integer.parseInt(origin));
			tableTrain.setInt(2, Integer.parseInt(dest));
			tableTrain.setString(3, travelDate);
			tableTrain.setString(4, travelPlus);
			tableTrain.setString(5, travelDate);
			tableTrain.setString(6, travelPlus);
			
			available_trains = tableTrain.executeQuery();

			PreparedStatement stops = conn.prepareStatement(
			"select stationName from Station where stationId in (select stationId from Train_Schedule where trainId = ? and routeId = ? and station_arrival_time >= ? and station_arrival_time <= ?)");

			int count = 0;
			while (available_trains.next()) {
				trainId = available_trains.getString(1);
				transitLine = available_trains.getString(2);
				arrivalTime = available_trains.getString(3);
				departureTime = available_trains.getString(4);
				routeId = available_trains.getString(5);
				one_way_fare.add(available_trains.getString(6));
				two_way_fare.add(available_trains.getString(7));
				weekly_fare.add(available_trains.getString(8));
				monthly_fare.add(available_trains.getString(9));
				number_of_stops.add(available_trains.getString(10));
				
				PreparedStatement dest_time = conn.prepareStatement(
				"select station_arrival_time from Train_Schedule where trainId = ? and routeId = ? and stationId = ? and station_arrival_time >= ? and station_arrival_time <=?");
				
				dest_time.setInt(1, Integer.parseInt(trainId));
				dest_time.setInt(2, Integer.parseInt(routeId));
				dest_time.setInt(3, Integer.parseInt(dest));
				dest_time.setString(4, travelDate);
				dest_time.setString(5, travelPlus);
				
				ResultSet getTime = dest_time.executeQuery();
				while (getTime.next()) {
					dest_arrival_time.add(getTime.getString(1));
				}
				
				stops.setInt(1, Integer.parseInt(trainId));
				stops.setInt(2, Integer.parseInt(routeId));
				stops.setString(3, arrivalTime);
				stops.setString(4, dest_arrival_time.get(count));
				count++;
				
				// adding Train schedule origin and destination inside an arraylist
				stmt.setInt(1, Integer.parseInt(available_trains.getString(11)));
				ResultSet origin_station = stmt.executeQuery();
				while (origin_station.next()) {
					origin_station_train_schedule.add(origin_station.getString("stationName"));
				}
				
				stmt.setInt(1, Integer.parseInt(available_trains.getString(12)));
				ResultSet destionation_station = stmt.executeQuery();
				while (destionation_station.next()) {
					destination_station_train_schedule.add(destionation_station.getString("stationName"));
				}

				ResultSet stopsList = stops.executeQuery();
				ArrayList<String> list = new ArrayList<String>();
				while (stopsList.next()) {
					list.add(stopsList.getString("stationName"));
				}
				listStops.add(list);
			}
			
			available_trains = tableTrain.executeQuery();

		} catch (Exception e) {
			e.printStackTrace();
			out.println("Error " + e.getMessage());
		}
		%>

		<p>
			Origin Station:
			<%
			out.println(originStation);
			%>
		</p>

		<p>
			Destination Station:
			<%
			out.println(destStation);
			%>
		</p>

		<h4>Train(s) Available from the Origin Station to the Destination Station:</h4>
		<div>
			<p>Click the button to sort the table :</p>
			<div class = "spbutton">
				<button onclick="sortOriginArrival()">Sort by arrival time</button>
				<button onclick="sortOriginDeparture()">Sort by departure time</button>
				<button onclick="sortDestinationArrival()">Sort by destination arrival time</button>
				<button onclick="sortFare()">Sort by Fare</button>
				<button onclick="sortOrigin()">Sort by Origin</button>
				<button onclick="sortDestination()">Sort by Destination</button>
			</div>
		</div>
		
		<form method="post" action="reserveTrain.jsp">
		<div>
			<script>
				// JavaScript functions for sorting
				function sortOriginArrival() {
					// Implementation would go here
				}

				function sortDestinationArrival() {
					// Implementation would go here
				}

				function sortOriginDeparture() {
					// Implementation would go here
				}

				function sortFare() {
					// Implementation would go here
				}
				
				function sortOrigin() {
					// Implementation would go here
				}
				
				function sortDestination() {
					// Implementation would go here
				}
			</script>

			<table BORDER="1" id="table">
				<tr>
					<th>Number</th>
					<th>Train_ID</th>
					<th>Transit Line Name</th>
					<th>Transit Line Origin</th>
					<th>Transit Line Destination</th>
					<th>Origin Station Arrival</th>
					<th>Origin Station Departure</th>
					<th>Destination Station Arrival</th>
					<th>Stops</th>
					<th>Trip Type</th>
					<th>Fare + Class_Type_Cost*</th>
					<th>Reserve</th>
				</tr>
				<%
					while (available_trains.next()) {
				%>
				<tr>
					<td><%=count_available + 1%></td>
					<td><%=available_trains.getString(1)%></td>
					<td><%=available_trains.getString(2)%></td>
					<td><%=origin_station_train_schedule.get(count_available) %></td>
					<td><%=destination_station_train_schedule.get(count_available) %></td>
					<td><%=available_trains.getString(3)%></td>
					<td><%=available_trains.getString(4)%></td>
					<td><%=dest_arrival_time.get(count_available).toString()%></td>
					<td><%=listStops.get(count_available).toString()%></td>
					<td><%=request.getParameter("type")%></td>
					<td>Not implemented</td>
					<td>
						<input type="radio" name="checkBox" id="check_box">
					</td>
				</tr>
				<%
					count_available++;
					}
				%>
			</table>
		</div>
		<br> <br>
		<div class="middle">
			<button onclick="selectRadio()">Reserve</button>
			<input type="hidden" id="username" name="username"
				value="<%=request.getParameter("username")%>"> 
			<input type="hidden" id="password" name="password"
				value="<%=request.getParameter("password")%>"> 
			<input type="hidden" id="origin_id" name="origin_id"
				value="<%=request.getParameter("origin")%>"> 
			<input type="hidden" id="dest_id" name="dest_id"
				value="<%=request.getParameter("dest")%>"> 
			<input type="hidden" id="train_id" name="train_id"> 
			<input type="hidden" id="transit_line_name" name="transit_line_name">
			<input type="hidden" id="arrival_time" name="arrival_time">
			<input type="hidden" id="dest_time" name="dest_time">
			<input type="hidden" id="final_dest_arrival" name="final_dest_arrival">
			<input type="hidden" id="trip_type" name="trip_type" value="<%=request.getParameter("type")%>">
			<input type="hidden" id="class_type" name="class_type"
				value="<%=request.getParameter("class_type")%>"> 
			<input type="hidden" id="fare" name="fare"> 
			<input type="hidden" id="origin_name" name="origin_name" value="<%=originStation%>">
			<input type="hidden" id="dest_name" name="dest_name"
				value="<%=destStation%>">
			<input type="hidden" id="click" name="click" value="<%= "Sign In" %>">
			<script>
				function selectRadio() {
					// Implementation would go here
				}
			</script>
		</div>
		</form>
	</div>
	<br>
	<br>
	<footer>
		<p>*Class Type Cost: This is the class type cost for the train. The class type cost is not included in the fare given in the above table. It will be added later. (Economy = Fare; Business: Fare + $10; First Class: Fare + $15)</p>
	</footer>
	<div>
		<% if(null!=request.getAttribute("errorMessage")) {
			out.println(request.getAttribute("errorMessage"));
		} %>
	</div>
</body>
</html>
