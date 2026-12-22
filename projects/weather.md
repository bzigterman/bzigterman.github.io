---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 08:23 AM CT, December 22</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-22_1423.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-22_1423_mobile.png" alt="" />
</picture>

Today's high is 61°, which is 10° **warmer** than yesterday. Tomorrow is expected to be 1° *colder* than today.

Currently:

- 53°
- Overcast
- 97% humidity
- 17 mph wind
- 98% cloud cover
- 52 AQI 🟨
- 1.16 inches of rain and 0.46 inches of snow expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Tue:  0.00"                  48 -------- 61
Wed:  1.15"      29 ------------------- 59
Thu:  0.07"   24 --- 29
Fri:  0.00"    25 --------- 40
<b>Sat:  0.00"           36 ------ 46</b>
<b>Sun:  0.00"          35 -------- 48</b>
Mon:  0.00"      29 -------- 42
Tue:  0.00"   24 ---- 30
Wed:  0.00"   24 ------ 34
Thu:  0.00"    26 --------- 40
Fri:  0.93"         34 ------- 45
<b>Sat:  0.04"         34 --------- 48</b>
<b>Sun:  0.00"       31 ------- 42</b>
Mon:  0.00"       30 ------ 40
Tue:  0.00"      28 ----- 37
Wed:  0.00"     27 ------- 38</code></pre>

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


