---
layout: page
title: Weather
permalink: /projects/weather/
imageurl: https://bzigterman.com/plots/temp_history.png
webappicon: /weather.png
---

## Champaign–Urbana Forecast

<p class="updated_time"> Latest data: 12:57 PM CT, January 02</p>

<picture>
  <source srcset="{{ site.baseurl }}/plots/weather_2027-01-02_1857.png"
          media="(min-width: 750px)">
  <img src="{{ site.baseurl }}/plots/weather_2027-01-02_1857_mobile.png" alt="" />
</picture>

Today's high is 43°, which is 8° *colder* than yesterday. Tomorrow is expected to be 3° **warmer** than today.

Currently:

- 42°
- Clear
- 56% humidity
- 13 mph wind
- 0% cloud cover
- 60 AQI 🟨
- 0.06 inches of rain expected in the next 48 hours

<h3>Outlook</h3>
<pre><code style="font-family: monospace; font-size: 0.75em;"><b>Sat:  0.00"     30 --------- 43</b>
<b>Sun:  0.00"    29 ------------- 46</b>
Mon:  0.06"              43 ------- 52
Tue:  0.10"              43 -- 45
Wed:  0.01"               44 --- 48
Thu:  0.00"                 47 ------- 56
Fri:  0.00"              43 ------------ 58
<b>Sat:  0.12"         35 ----- 43</b>
<b>Sun:  0.00"        34 ----------- 49</b>
Mon:  0.00"           38 ---------- 52
Tue:  0.00"           38 ------------ 54
Wed:  0.09"             41 ----------- 56
Thu:  0.11"           38 ------------- 56
Fri:  0.13"       33 ---------- 46
<b>Sat:  0.36"      31 ------- 41</b>
<b>Sun:  0.00"   28 ----- 34</b></code></pre>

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




