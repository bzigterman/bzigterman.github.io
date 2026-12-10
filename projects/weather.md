---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 12:31 PM CT, December 10</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2026-12-10_1831.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2026-12-10_1831_mobile.png" alt="" />
</picture>

Today's high is 46°, which is 3° *colder* than yesterday. Tomorrow is expected to be 2° *colder* than today.

Currently:

- 46°
- Overcast
- 74% humidity
- 2 mph wind
- 100% cloud cover
- 53 AQI 🟨
- 0.01 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Thu:  0.02"         31 --------- 46
Fri:  0.00"         30 -------- 44
<b>Sat:  0.05"             37 ---------- 53</b>
<b>Sun:  0.11"          32 ---------- 48</b>
Mon:  0.40"   21 ------- 32
Tue:  0.00"   21 -------- 33
Wed:  0.00"       27 -------- 41
Thu:  0.00"        29 ------ 38
Fri:  0.04"       28 ------ 37
<b>Sat:  0.00"         30 -------- 44</b>
<b>Sun:  0.00"           33 --------- 49</b>
Mon:  0.00"                  45 -------- 58
Tue:  0.00"                  45 ------- 57
Wed:  0.54"                42 ------ 52
Thu:  0.00"              39 -------- 51
Fri:  0.00"              39 --------- 53</code></pre>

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


