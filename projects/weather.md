---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 07:30 PM CT, December 22</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-23_0130.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-23_0130_mobile.png" alt="" />
</picture>

Today's high is 60°, which is 10° **warmer** than yesterday. Tomorrow is expected to be 0° *colder* than today.

Currently:

- 55°
- Breezy and Overcast
- 88% humidity
- 13 mph wind
- 100% cloud cover
- 39 AQI 🟩
- 0.03 inches of rain in the past 24 hours
- 0.77 inches of snow and 0.72 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Tue:  0.05"                  48 -------- 60
Wed:  0.25"      29 -------------------- 60
Thu:  0.11"    25 --- 30
Fri:  0.00"    25 --------- 40
<b>Sat:  0.00"           36 ------- 47</b>
<b>Sun:  0.00"        31 ------- 43</b>
Mon:  0.00"     27 ------- 38
Tue:  0.00"   24 ------- 34
Wed:  0.00"   24 -------- 36
Thu:  0.00"   24 --------- 38
Fri:  0.04"     27 ------ 37
<b>Sat:  0.11"          34 -------- 48</b>
<b>Sun:  0.00"           36 ------- 48</b>
Mon:  0.12"                44 ----- 52
Tue:  0.45"              41 -- 44
Wed:  0.22"           36 ----- 45</code></pre>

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


