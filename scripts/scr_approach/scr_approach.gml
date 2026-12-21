function scr_approach(current, goal, speed){
    if (current < goal) { 
        current += speed;
        
        if (current > goal) return goal;
    } else {
        current -= speed;
        
        if (current < goal) return goal;
    }
    
    return current;
}
