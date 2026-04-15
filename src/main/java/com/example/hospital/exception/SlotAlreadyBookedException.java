
package com.example.hospital.exception;

/**
 *
 * @author Jyoti.Prajapati
 */
public class SlotAlreadyBookedException extends RuntimeException{
    public SlotAlreadyBookedException(String message) {
        super(message);
    }

}
