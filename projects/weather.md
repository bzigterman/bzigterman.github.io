---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 07:29 PM CT, December 24</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-25_0129.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-25_0129_mobile.png" alt="" />
</picture>

Today's high is 28°, which is 30° *colder* than yesterday. Tomorrow is expected to be 10° **warmer** than today.

Currently:

- 25°
- Breezy and Mostly Cloudy
- 56% humidity
- 15 mph wind
- 76% cloud cover
- 32 AQI 🟩
- 0.03 inches of snow in the past 24 hours
- 0.01 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Thu:  0.00"      23 ----- 28
Fri:  0.00"    21 ---------------- 38
<b>Sat:  0.05"                34 --------- 43</b>
<b>Sun:  0.00"               33 ---------- 43</b>
Mon:  0.00"              32 --------- 41
Tue:  0.00"              31 ---------- 42
Wed:  0.00"            29 ---------- 40
Thu:  0.00"            29 --------- 39
Fri:  0.00"          27 ---------- 38
<b>Sat:  0.00"          27 ---------- 38</b>
<b>Sun:  0.00"           28 ------------- 42</b>
Mon:  0.00"             30 ---------- 41
Tue:  0.36"                 35 ----- 40
Wed:  0.10"                   37 --- 40
Thu:  0.36"                 35 ----- 40
Fri:  0.00"                 35 ----- 40</code></pre>

The current weather is posted regularly on Mastodon <a rel="me" href="https://mastodon.social/@ChampaignWeather">@ChampaignWeather@mastodon.social</a>

## [Compare Forecast Models »]({{ site.baseurl }}/projects/weather/forecasts)



## Temperature History

<iframe src="/interactive/champaign_weather_year.html" width="100%" height="500"> 
</iframe>

The chart above is my attempt at recreating the classic [*New York Times* weather chart](https://www.nytimes.com/interactive/2016/02/18/upshot/the-times-classic-weather-chart-now-online-with-3000-cities.html), which was [highlighted by Ed Tufte](https://www.edwardtufte.com/bboard/q-and-a-fetch-msg?msg_id=00014g) in his book *The Visual Display of Quantitative Information*.

## [Seasonal Forecast »]({{ site.baseurl }}/projects/weather/seasonal)

<picture>
  <source srcset="{{ site.baseurl }}/plots/temp_history.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/temp_history_mobile.png" alt="" />
</picture>

## [Soil »]({{ site.baseurl }}/projects/weather/soil)

## Severe Thunderstorm Outlook

![](https://www.spc.noaa.gov/products/activity_loop.gif)

<p class="updated_time">Source: <a href="https://www.spc.noaa.gov">NOAA/NWS Storm Prediction Center</a>.</p> 


## Winter Storm Severity Index

![](https://www.wpc.ncep.noaa.gov/wwd/wssi/images/WSSI_Overall_CONUS.png)

<p class="updated_time">Source: <a href="https://www.wpc.ncep.noaa.gov/wwd/wssi/wssi.php">NOAA/NWS Weather Prediction Center</a>.</p> 


