def recommend_transport(distance):
    if distance < 5:
        return "bike"
    elif distance < 15:
        return "car"
    elif distance < 30:
        return "bus"
    else:
        return "train"