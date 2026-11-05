.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern aTaskinvdeadped:byte
extern g_ikChainMan:byte
extern sub_696f90:near
public CTaskComplexInvestigateDeadPed__m20
public loc_69788a
public loc_6978a0
public loc_6978b6
public loc_6978f8
public loc_69791c
public loc_697932
public loc_697941
public loc_697946
public loc_697949
public loc_697955
public loc_697958
public loc_697985
.text segment byte public use32 'CODE'
CTaskComplexInvestigateDeadPed__m20:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 0386h
jg near ptr loc_6978f8
je short loc_6978b6
cmp eax, 0CBh
je short loc_6978a0
cmp eax, 0190h
je short loc_69788a
cmp eax, 0384h
jne near ptr loc_697985
mov ecx, dword ptr [esp + 0Ch]
push ecx
push 0516h
mov ecx, esi
call near ptr sub_696f90
pop edi
pop esi
ret 4
loc_69788a:
mov edx, dword ptr [esp + 0Ch]
push edx
push 0384h
mov ecx, esi
call near ptr sub_696f90
pop edi
pop esi
ret 4
loc_6978a0:
mov eax, dword ptr [esp + 0Ch]
push eax
push 0387h
mov ecx, esi
call near ptr sub_696f90
pop edi
pop esi
ret 4
loc_6978b6:
mov ecx, dword ptr [esi + 038h]
mov edx, dword ptr [esi + 0Ch]
mov edi, dword ptr [esp + 0Ch]
push 0
push 3
push 01F4h
push 03E800000h
push 0
push 0
push 5
push ecx
push edx
push edi
push offset aTaskinvdeadped
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
push edi
push 04BAh
mov ecx, esi
call near ptr sub_696f90
pop edi
pop esi
ret 4
loc_6978f8:
cmp eax, 0387h
je short loc_69791c
cmp eax, 04BAh
jne short loc_697985
mov eax, dword ptr [esp + 0Ch]
push eax
push 0190h
mov ecx, esi
call near ptr sub_696f90
pop edi
pop esi
ret 4
loc_69791c:
push ebx
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
push ebp
lea ebp, [eax + 030h]
jne short loc_697941
lea ebp, [ebx + 4]
lea edi, [ebx + 4]
loc_697932:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_697946
add ecx, 030h
jmp short loc_697949
loc_697941:
lea edi, [eax + 030h]
jmp short loc_697932
loc_697946:
lea ecx, [eax + 4]
loc_697949:
mov edx, dword ptr [eax + 014h]
test edx, edx
je short loc_697955
lea eax, [edx + 030h]
jmp short loc_697958
loc_697955:
add eax, 4
loc_697958:
mov edx, dword ptr [ebp + 4]
mov ecx, dword ptr [ecx + 4]
push edx
mov edx, dword ptr [edi]
push edx
mov edx, dword ptr [eax]
push ecx
push edx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esi + 028h]
add esp, 010h
push ebx
push 0386h
mov ecx, esi
call near ptr sub_696f90
pop ebp
pop ebx
pop edi
pop esi
ret 4
loc_697985:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
