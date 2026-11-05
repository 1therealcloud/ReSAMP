.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_668d50:near
public CTask_86FE58__m20
public loc_66e002
public loc_66e013
public loc_66e024
.text segment byte public use32 'CODE'
CTask_86FE58__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 0CBh
je short loc_66e013
sub eax, 02B9h
je short loc_66e002
sub eax, 2
jne short loc_66e024
push 0516h
mov ecx, esi
call near ptr sub_668d50
pop edi
pop esi
ret 4
loc_66e002:
push 0CBh
mov ecx, esi
call near ptr sub_668d50
pop edi
pop esi
ret 4
loc_66e013:
push 0386h
mov ecx, esi
call near ptr sub_668d50
pop edi
pop esi
ret 4
loc_66e024:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
