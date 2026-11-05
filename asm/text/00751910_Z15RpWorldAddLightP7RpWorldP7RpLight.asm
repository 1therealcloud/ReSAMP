.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern unk_c925b0:byte
public _Z15RpWorldAddLightP7RpWorldP7RpLight
public loc_75192e
public loc_75193e
public loc_751941
.text segment byte public use32 'CODE'
_Z15RpWorldAddLightP7RpWorldP7RpLight:
mov eax, dword ptr ds:[unk_c925b0]
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
mov edi, dword ptr [esp + 0Ch]
mov dword ptr [eax + esi*1], edi
mov al, byte ptr [esi + 1]
cmp al, 080h
jae short loc_75192e
lea eax, [edi + 03Ch]
jmp short loc_751941
loc_75192e:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_75193e
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_75193e:
lea eax, [edi + 034h]
loc_751941:
mov edx, dword ptr [eax]
lea ecx, [esi + 034h]
mov dword ptr [esi + 038h], eax
mov dword ptr [ecx], edx
mov edx, dword ptr [eax]
mov dword ptr [edx + 4], ecx
mov dword ptr [eax], ecx
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
