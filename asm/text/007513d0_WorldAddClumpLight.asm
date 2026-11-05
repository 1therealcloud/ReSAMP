.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern unk_c925b0:byte
public _WorldAddClumpLight
public loc_7513ee
public loc_7513fe
public loc_751401
.text segment byte public use32 'CODE'
_WorldAddClumpLight:
mov eax, dword ptr ds:[unk_c925b0]
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
mov dword ptr [eax + esi*1], edi
mov al, byte ptr [esi + 1]
cmp al, 080h
jae short loc_7513ee
lea eax, [edi + 03Ch]
jmp short loc_751401
loc_7513ee:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_7513fe
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_7513fe:
lea eax, [edi + 034h]
loc_751401:
mov edx, dword ptr [eax]
lea ecx, [esi + 034h]
mov dword ptr [esi + 038h], eax
pop edi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax]
mov dword ptr [edx + 4], ecx
mov dword ptr [eax], ecx
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
