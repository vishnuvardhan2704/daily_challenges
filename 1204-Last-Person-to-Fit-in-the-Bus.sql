with tem_cumu as (
    select *, sum(weight) over (order by turn ASC ) as tot_ from Queue 
)
select t.person_name from tem_cumu t where tot_<=1000 order by tot_ DESC Limit 1
