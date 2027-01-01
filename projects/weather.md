---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 02:50 PM CT, January 01</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2027-01-01_2050.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2027-01-01_2050_mobile.png" alt="" />
</picture>

Today's high is 50°, which is 8° **warmer** than yesterday. Tomorrow is expected to be 8° *colder* than today.

Currently:

- 52°
- Clear
- 75% humidity
- 2 mph wind
- 12% cloud cover
- 51 AQI 🟨

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;">Fri:  0.00"        36 ---------- 50
<b>Sat:  0.00"    30 -------- 42</b>
<b>Sun:  0.00"   29 ---------- 44</b>
Mon:  0.22"           41 ----- 47
Tue:  0.05"            42 - 43
Wed:  0.00"            42 -------- 53
Thu:  0.00"                   52 ------- 62
Fri:  0.45"                   52 --- 56
<b>Sat:  1.20"            42 ------- 52</b>
<b>Sun:  1.35"          39 --- 43</b>
Mon:  0.48"        36 -- 39
Tue:  0.32"       34 - 36
Wed:  0.09"      33 - 34
Thu:  0.00"     31 -- 35
Fri:  0.02"   29 -------- 40
<b>Sat:  0.11"      33 --- 37</b></code></pre>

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




