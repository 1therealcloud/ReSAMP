.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTheScripts24ScriptAttachedAnimGroupsE:byte
extern _ZN11CTheScripts28VehicleModelsBlockedByScriptE:byte
extern _sub_402FCF:near
extern unk_a44854:byte
public _ZN11CTheScripts48AddToListOfSpecialAnimGroupsAttachedToCharModelsEiPc
public loc_47476c
public loc_47477b
public loc_47479b
public loc_47479f
public loc_4747a4
public loc_4747aa
public loc_4747b3
public loc_4747eb
public loc_4747f5
.text segment byte public use32 'CODE'
_ZN11CTheScripts48AddToListOfSpecialAnimGroupsAttachedToCharModelsEiPc:
push ecx
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
push esi
push edi
mov dword ptr [esp + 010h], 0
or edx, 0FFFFFFFFh
mov edi, offset _ZN11CTheScripts24ScriptAttachedAnimGroupsE
lea esp, [esp]
loc_47476c:
mov eax, dword ptr [edi]
cmp eax, dword ptr [esp + 018h]
jne short loc_4747aa
mov esi, ebp
lea eax, [edi + 4]
lea ecx, [ecx]
loc_47477b:
mov bl, byte ptr [eax]
mov cl, bl
cmp bl, byte ptr [esi]
jne short loc_47479f
test cl, cl
je short loc_47479b
mov bl, byte ptr [eax + 1]
mov cl, bl
cmp bl, byte ptr [esi + 1]
jne short loc_47479f
add eax, 2
add esi, 2
test cl, cl
jne short loc_47477b
loc_47479b:
xor eax, eax
jmp short loc_4747a4
loc_47479f:
sbb eax, eax
sbb eax, -1
loc_4747a4:
test eax, eax
je short loc_4747f5
jmp short loc_4747b3
loc_4747aa:
cmp eax, -1
jne short loc_4747b3
mov edx, dword ptr [esp + 010h]
loc_4747b3:
mov esi, dword ptr [esp + 010h]
inc esi
add edi, 014h
cmp edi, offset _ZN11CTheScripts28VehicleModelsBlockedByScriptE
mov dword ptr [esp + 010h], esi
jl short loc_47476c
cmp edx, -1
je short loc_4747f5
mov eax, dword ptr [esp + 018h]
lea ecx, [edx + edx*4]
shl ecx, 2
lea edx, [ecx + unk_a44854]
mov dword ptr [ecx + _ZN11CTheScripts24ScriptAttachedAnimGroupsE], eax
mov eax, ebp
sub edx, ebp
jmp short loc_4747eb
nop
nop
nop
loc_4747eb:
mov cl, byte ptr [eax]
mov byte ptr [eax + edx*1], cl
inc eax
test cl, cl
jne short loc_4747eb
loc_4747f5:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
jmp near ptr _sub_402FCF+18
.text ends
end
