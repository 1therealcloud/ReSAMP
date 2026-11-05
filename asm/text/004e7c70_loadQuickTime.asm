.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g_quickTimeLoaded:byte
extern quickTimeShit1:near
extern quickTimeShit2:near
public _loadQuickTime
public loc_4e7c92
public loc_4e7c9b
.text segment byte public use32 'CODE'
_loadQuickTime:
mov al, byte ptr ds:[g_quickTimeLoaded]
test al, al
jne short loc_4e7c92
push 0
call near ptr quickTimeShit1
add esp, 4
test ax, ax
jne short loc_4e7c9b
call near ptr quickTimeShit2
test ax, ax
jne short loc_4e7c9b
loc_4e7c92:
mov byte ptr ds:[g_quickTimeLoaded], 1
xor eax, eax
loc_4e7c9b:
xor ecx, ecx
test ax, ax
sete cl
mov al, cl
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
