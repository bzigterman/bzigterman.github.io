---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 02:09 AM CT, January 01</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2027-01-01_0809.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2027-01-01_0809_mobile.png" alt="" />
</picture>

Today's high is 49°, which is 7° **warmer** than yesterday. Tomorrow is expected to be 6° *colder* than today.

Currently:

- 34°
- Mostly Cloudy
- 69% humidity
- 6 mph wind
- 82% cloud cover
- 60 AQI 🟨

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Fri:  0.00"     33 ------------- 49
<b>Sat:  0.00"    32 --------- 43</b>
<b>Sun:  0.00"     33 --------- 44</b>
Mon:  0.00"            42 ------ 49
Tue:  0.01"             43 -- 45
Wed:  0.10"              44 ----- 50
Thu:  0.00"                   50 ------ 57
Fri:  0.00"                     52 ---- 57
<b>Sat:  0.00"                    51 ---- 56</b>
<b>Sun:  0.00"               45 ------ 52</b>
Mon:  0.20"                46 -- 49
Tue:  0.07"           41 ------ 47
Wed:  0.01"         38 -- 41
Thu:  0.00"     34 ------- 42
Fri:  0.00"       36 ---- 40</code></pre>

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




