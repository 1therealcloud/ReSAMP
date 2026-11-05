.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern UVAnimOffset:byte
extern _RtAnimInterpolatorSetCurrentTime:near
public _RpMaterialUVAnimSetCurrentTime
public loc_7cc48a
public loc_7cc49a
.text segment byte public use32 'CODE'
_RpMaterialUVAnimSetCurrentTime:
mov eax, dword ptr ds:[UVAnimOffset]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, 8
lea esi, [eax + ebp*1 + 8]
loc_7cc48a:
mov eax, dword ptr [esi]
test eax, eax
je short loc_7cc49a
push ebx
push eax
call near ptr _RtAnimInterpolatorSetCurrentTime
add esp, 8
loc_7cc49a:
add esi, 4
dec edi
jne short loc_7cc48a
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
