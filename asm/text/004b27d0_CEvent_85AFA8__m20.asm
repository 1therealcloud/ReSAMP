.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z16FindPlayerWantedi:near
extern _ZN7CWanted13RegisterCrimeE10eCrimeTypeRK7CVectorjb:near
public _CEvent_85AFA8__m20
public loc_4b2803
public loc_4b2814
public loc_4b281d
public loc_4b2820
public loc_4b282c
public loc_4b283d
.text segment byte public use32 'CODE'
_CEvent_85AFA8__m20:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
call dword ptr [eax + 01Ch]
test al, al
je short loc_4b283d
mov ecx, dword ptr [esi + 0Ch]
cmp dword ptr [ecx + 0598h], 6
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
jne short loc_4b2814
test ecx, ecx
je short loc_4b2803
mov edx, dword ptr [eax + 0460h]
push 0
push edx
add ecx, 030h
push ecx
push 0Bh
jmp short loc_4b282c
loc_4b2803:
mov edx, dword ptr [eax + 0460h]
push 0
push edx
lea ecx, [eax + 4]
push ecx
push 0Bh
jmp short loc_4b282c
loc_4b2814:
test ecx, ecx
je short loc_4b281d
add ecx, 030h
jmp short loc_4b2820
loc_4b281d:
lea ecx, [eax + 4]
loc_4b2820:
mov eax, dword ptr [eax + 0460h]
push 0
push eax
push ecx
push 0Ah
loc_4b282c:
push -1
call near ptr _Z16FindPlayerWantedi
mov ecx, eax
add esp, 4
call near ptr _ZN7CWanted13RegisterCrimeE10eCrimeTypeRK7CVectorjb
loc_4b283d:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
