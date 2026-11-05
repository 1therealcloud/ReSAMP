.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern unk_c925b0:byte
public _WorldCopyLightExt
public loc_750cf5
public loc_750d05
public loc_750d08
public loc_750d1e
.text segment byte public use32 'CODE'
_WorldCopyLightExt:
mov eax, dword ptr ds:[unk_c925b0]
mov ecx, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [eax + ecx*1]
test edi, edi
je short loc_750d1e
mov esi, dword ptr [esp + 0Ch]
mov dword ptr [eax + esi*1], edi
mov al, byte ptr [esi + 1]
cmp al, 080h
jae short loc_750cf5
lea eax, [edi + 03Ch]
jmp short loc_750d08
loc_750cf5:
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_750d05
push eax
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_750d05:
lea eax, [edi + 034h]
loc_750d08:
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
loc_750d1e:
mov eax, dword ptr [esp + 0Ch]
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
