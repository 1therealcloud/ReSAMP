.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4f3f60:near
public _sub_4F4060
public loc_4f4070
.text segment byte public use32 'CODE'
_sub_4F4060:
push esi
mov esi, dword ptr [esp + 8]
mov eax, esi
push edi
lea edi, [eax + 1]
jmp short loc_4f4070
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4f4070:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_4f4070
sub eax, edi
push eax
push esi
call near ptr sub_4f3f60
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
