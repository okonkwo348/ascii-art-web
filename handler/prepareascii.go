package handler

import (
	"ascii-art-web/logic"
	"errors"
	"fmt"
	"log"
)

func prepareASCII(text string, banner string) (string, error) {

	if text == "" {
		log.Print("Empty Banner")
		return "", errors.New("Input a string .")
	}

	if banner == "" {
		log.Print("Empty banner")
		return "", errors.New("Select a banner")
	}

	if banner != "standard" && banner != "shadow" && banner != "thinkertoy" {
		return "", errors.New("Wrong banner")
	}

	bannerPath := "banner/" + banner + ".txt"
	log.Println(bannerPath)
	generate, err := logic.Generate(text, bannerPath)
	if err != nil {
		return "", fmt.Errorf("generate ascii: %w", err)
	}

	return generate, nil
}
