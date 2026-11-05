.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld7PlayersE:byte
extern unk_b7cf28:byte
public _sub_441420
public loc_441438
.text segment byte public use32 'CODE'
_sub_441420:
mov eax, dword ptr ds:[_ZN6CWorld7PlayersE]
test eax, eax
je short loc_441438
mov eax, dword ptr ds:[unk_b7cf28]
test eax, eax
je short loc_441438
mov eax, 1
ret
loc_441438:
xor eax, eax
ret
db 090h,090h,090h,090h,090h
.text ends
end
