.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_44d520:near
public sub_6a3820
public loc_6a3840
.text segment byte public use32 'CODE'
sub_6a3820:
push esi
mov esi, ecx
test byte ptr [esi + 03DBh], 3
je short loc_6a3840
call near ptr sub_44d520
test al, al
jne short loc_6a3840
mov eax, dword ptr [esi]
mov ecx, esi
pop esi
jmp dword ptr [eax + 0D8h]
loc_6a3840:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
