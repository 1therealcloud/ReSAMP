.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVehicleStructInternal__constructor:near
extern CVehicleStructInternal__destructor:near
extern __vector_constructor:near
public _ZN17CVehicleModelInfo17CVehicleStructureC2Ev
public loc_4c8db0
public loc_4c8dd0
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo17CVehicleStructureC2Ev:
sub esp, 0Ch
push ebx
push ebp
push esi
push edi
push offset CVehicleStructInternal__destructor
push offset CVehicleStructInternal__constructor
push 012h
mov esi, ecx
push 020h
lea eax, [esi + 0B4h]
push eax
call near ptr __vector_constructor
mov dword ptr [esp + 010h], 0
mov edi, dword ptr [esp + 010h]
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 018h], 0
mov ebx, dword ptr [esp + 018h]
mov eax, esi
mov ecx, 0Fh
mov edi, edi
loc_4c8db0:
mov ebp, eax
mov dword ptr [ebp], edi
mov dword ptr [ebp + 4], edx
add eax, 0Ch
dec ecx
mov dword ptr [ebp + 8], ebx
jne short loc_4c8db0
lea eax, [esi + 0D0h]
mov ecx, 012h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4c8dd0:
mov dword ptr [eax], 0FFFFFFFFh
add eax, 020h
dec ecx
jne short loc_4c8dd0
xor eax, eax
lea edi, [esi + 02F4h]
mov ecx, 6
rep stosd
pop edi
mov byte ptr [esi + 030Ch], al
mov dword ptr [esi + 0310h], eax
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
