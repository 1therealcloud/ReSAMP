.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CCarGenerator5SetupEffffisshhhtthh:near
extern _ZN17CTheCarGenerators17CarGeneratorArrayE:byte
extern _ZN17CTheCarGenerators18NumOfCarGeneratorsE:byte
extern unk_c27aed:byte
extern unk_c2b96d:byte
public _ZN17CTheCarGenerators18CreateCarGeneratorEffffisshhhtthh
public loc_6f31b9
public loc_6f31bd
public loc_6f31c5
public loc_6f31da
.text segment byte public use32 'CODE'
_ZN17CTheCarGenerators18CreateCarGeneratorEffffisshhhtthh:
mov ecx, dword ptr [esp + 014h]
cmp ecx, -1
je short loc_6f31bd
cmp ecx, 0190h
jl short loc_6f31b9
cmp ecx, 0276h
jle short loc_6f31bd
loc_6f31b9:
or eax, 0FFFFFFFFh
ret
loc_6f31bd:
push esi
xor esi, esi
mov eax, offset unk_c27aed
loc_6f31c5:
cmp byte ptr [eax], 0
je short loc_6f31da
add eax, 020h
inc esi
cmp eax, offset unk_c2b96d
jl short loc_6f31c5
or eax, 0FFFFFFFFh
pop esi
ret
loc_6f31da:
mov eax, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 038h]
push edx
mov edx, dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 038h]
push edx
mov edx, dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 038h]
push edx
mov edx, dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 038h]
push edx
mov edx, dword ptr [esp + 030h]
push eax
mov eax, dword ptr [esp + 030h]
push ecx
mov ecx, dword ptr [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
push eax
push ecx
mov ecx, esi
shl ecx, 5
add ecx, offset _ZN17CTheCarGenerators17CarGeneratorArrayE
call near ptr _ZN13CCarGenerator5SetupEffffisshhhtthh
inc dword ptr ds:[_ZN17CTheCarGenerators18NumOfCarGeneratorsE]
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
