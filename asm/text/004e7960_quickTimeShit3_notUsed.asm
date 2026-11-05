.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g_quickTimeLoaded:byte
extern quickTimeShit1:near
extern quickTimeShit2:near
public quickTimeShit3_notUsed
public loc_4e7982
public loc_4e798c
.text segment byte public use32 'CODE'
quickTimeShit3_notUsed:
mov al, byte ptr ds:[g_quickTimeLoaded]
test al, al
jne short loc_4e7982
push 0
call near ptr quickTimeShit1
add esp, 4
test ax, ax
jne short loc_4e798c
call near ptr quickTimeShit2
test ax, ax
jne short loc_4e798c
loc_4e7982:
mov byte ptr ds:[g_quickTimeLoaded], 1
xor ax, ax
loc_4e798c:
ret
db 090h,090h,090h
.text ends
end
