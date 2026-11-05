.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:near
extern unk_b6f081:byte
extern unk_b6f338:byte
public _Z26CameraObscuredByWaterLevelv
public loc_50b873
public loc_50b878
.text segment byte public use32 'CODE'
_Z26CameraObscuredByWaterLevelv:
push ecx
push esi
movzx esi, byte ptr ds:[unk_b6f081]
imul esi, esi, 0238h
push 0
push 1
add esi, offset unk_b6f338
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esi + 4]
lea eax, [esp + 0Ch]
push eax
mov eax, dword ptr [esi]
push ecx
push edx
push eax
call near ptr _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
add esp, 018h
test al, al
je short loc_50b873
fld dword ptr [esp + 4]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_50b878
loc_50b873:
xor al, al
pop esi
pop ecx
ret
loc_50b878:
mov al, 1
pop esi
pop ecx
ret
db 090h,090h,090h
.text ends
end
