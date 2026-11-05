.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngine7RestartEv:near
extern _ZN5CGame10InitialiseEPKc:near
extern aDataGta_dat:byte
extern unk_ba67a5:byte
extern unk_ba67a8:byte
extern version_number:byte
public _Z14InitialiseGamev
public loc_53e5b0
.text segment byte public use32 'CODE'
_Z14InitialiseGamev:
push offset aDataGta_dat
mov word ptr ds:[version_number], 04Eh
call near ptr _ZN5CGame10InitialiseEPKc
add esp, 4
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngine7RestartEv
mov al, byte ptr ds:[unk_ba67a8]
test al, al
je short loc_53e5b0
mov byte ptr ds:[unk_ba67a5], 1
loc_53e5b0:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
