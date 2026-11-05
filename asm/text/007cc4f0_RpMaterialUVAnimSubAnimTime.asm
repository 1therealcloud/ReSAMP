.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern UVAnimOffset:byte
extern _RtAnimInterpolatorSubAnimTime:near
public _RpMaterialUVAnimSubAnimTime
public loc_7cc50a
public loc_7cc51a
.text segment byte public use32 'CODE'
_RpMaterialUVAnimSubAnimTime:
mov eax, dword ptr ds:[UVAnimOffset]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, 8
lea esi, [eax + ebp*1 + 8]
loc_7cc50a:
mov eax, dword ptr [esi]
test eax, eax
je short loc_7cc51a
push ebx
push eax
call near ptr _RtAnimInterpolatorSubAnimTime
add esp, 8
loc_7cc51a:
add esi, 4
dec edi
jne short loc_7cc50a
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
