.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern UVAnimOffset:byte
extern _RtAnimInterpolatorAddAnimTime:near
public _RpMaterialUVAnimAddAnimTime
public loc_7cc4ca
public loc_7cc4da
.text segment byte public use32 'CODE'
_RpMaterialUVAnimAddAnimTime:
mov eax, dword ptr ds:[UVAnimOffset]
push ebx
mov ebx, dword ptr [esp + 0Ch]
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, 8
lea esi, [eax + ebp*1 + 8]
loc_7cc4ca:
mov eax, dword ptr [esi]
test eax, eax
je short loc_7cc4da
push ebx
push eax
call near ptr _RtAnimInterpolatorAddAnimTime
add esp, 8
loc_7cc4da:
add esi, 4
dec edi
jne short loc_7cc4ca
pop edi
mov eax, ebp
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
