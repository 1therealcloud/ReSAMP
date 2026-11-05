.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CRunningScript17UpdateCompareFlagEh
public loc_4859e5
public loc_4859e9
public loc_4859fe
public loc_485a16
public loc_485a2c
public loc_485a3a
public loc_485a42
.text segment byte public use32 'CODE'
_ZN14CRunningScript17UpdateCompareFlagEh:
mov al, byte ptr [ecx + 0D2h]
test al, al
je short loc_4859e5
mov al, byte ptr [esp + 4]
test al, al
sete dl
jmp short loc_4859e9
loc_4859e5:
mov dl, byte ptr [esp + 4]
loc_4859e9:
mov ax, word ptr [ecx + 0D0h]
test ax, ax
jne short loc_4859fe
mov byte ptr [ecx + 0C5h], dl
ret 4
loc_4859fe:
db 066h,03Dh,01h,00h ; cmp ax, 1
jb short loc_485a16
db 066h,03Dh,08h,00h ; cmp ax, 8
ja short loc_485a16
and byte ptr [ecx + 0C5h], dl
db 066h,03Dh,01h,00h ; cmp ax, 1
jmp short loc_485a2c
loc_485a16:
db 066h,03Dh,015h,00h ; cmp ax, 0x15
jb short loc_485a42
db 066h,03Dh,01Ch,00h ; cmp ax, 0x1c
ja short loc_485a42
or byte ptr [ecx + 0C5h], dl
db 066h,03Dh,015h,00h ; cmp ax, 0x15
loc_485a2c:
jne short loc_485a3a
mov word ptr [ecx + 0D0h], 0
ret 4
loc_485a3a:
dec eax
mov word ptr [ecx + 0D0h], ax
loc_485a42:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
