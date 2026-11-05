.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_640be0:near
public CTask_86E7A4__m20
public loc_643fb1
public loc_643fc7
public loc_643fdd
public loc_643ffa
.text segment byte public use32 'CODE'
CTask_86E7A4__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 02C0h
je short loc_643fdd
sub eax, 5
je short loc_643fc7
sub eax, 0BFh
jne short loc_643ffa
loc_643fb1:
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0516h
mov ecx, esi
call near ptr sub_640be0
pop edi
pop esi
ret 4
loc_643fc7:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0516h
mov ecx, esi
call near ptr sub_640be0
pop edi
pop esi
ret 4
loc_643fdd:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_643fb1
mov eax, dword ptr [esp + 0Ch]
push eax
push 0384h
mov ecx, esi
call near ptr sub_640be0
pop edi
pop esi
ret 4
loc_643ffa:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
