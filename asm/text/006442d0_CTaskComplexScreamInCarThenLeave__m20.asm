.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_642510:near
public CTaskComplexScreamInCarThenLeave__m20
public loc_644300
public loc_644316
.text segment byte public use32 'CODE'
CTaskComplexScreamInCarThenLeave__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
sub eax, 02C2h
je short loc_644300
sub eax, 3
jne short loc_644316
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 02C2h
mov ecx, esi
call near ptr sub_642510
pop edi
pop esi
ret 4
loc_644300:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0516h
mov ecx, esi
call near ptr sub_642510
pop edi
pop esi
ret 4
loc_644316:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h
.text ends
end
