.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_72ed80:near
extern unk_c87b40:byte
extern unk_c87b88:byte
public _sub_72F3F0
public loc_72f40c
public loc_72f417
.text segment byte public use32 'CODE'
_sub_72F3F0:
push esi
mov esi, dword ptr [esp + 8]
cmp esi, 0800h
ja short loc_72f40c
push esi
mov ecx, offset unk_c87b88
call near ptr sub_72ed80
test eax, eax
jne short loc_72f417
loc_72f40c:
push esi
mov ecx, offset unk_c87b40
call near ptr sub_72ed80
loc_72f417:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
