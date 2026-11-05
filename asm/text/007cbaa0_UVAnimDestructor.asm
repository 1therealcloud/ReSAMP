.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern UVAnimOffset:byte
extern _RtAnimAnimationDestroy:near
extern _RtAnimInterpolatorDestroy:near
extern _RwEngineInstance:byte
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
extern unk_c978f4:byte
public _UVAnimDestructor
public loc_7cbab2
public loc_7cbac2
public loc_7cbad7
public loc_7cbb0a
public loc_7cbb13
.text segment byte public use32 'CODE'
_UVAnimDestructor:
mov eax, dword ptr ds:[UVAnimOffset]
mov ecx, dword ptr [esp + 4]
push ebx
push ebp
push esi
push edi
lea edi, [eax + ecx*1]
xor esi, esi
loc_7cbab2:
mov eax, dword ptr [edi + esi*4]
test eax, eax
je short loc_7cbac2
push eax
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 4
loc_7cbac2:
mov dword ptr [edi + esi*4], 0
inc esi
cmp esi, 2
jb short loc_7cbab2
lea ebx, [edi + 8]
mov ebp, 8
loc_7cbad7:
mov esi, dword ptr [ebx]
test esi, esi
je short loc_7cbb13
mov edi, dword ptr [esi]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [eax + 040h]
dec ecx
mov dword ptr [eax + 040h], ecx
jne short loc_7cbb0a
mov edx, dword ptr [edi + 014h]
mov eax, dword ptr ds:[unk_c978f4]
mov ecx, dword ptr ds:[_RwEngineInstance]
push edx
push eax
call dword ptr [ecx + 0148h]
push edi
call near ptr _RtAnimAnimationDestroy
add esp, 0Ch
loc_7cbb0a:
push esi
call near ptr _RtAnimInterpolatorDestroy
add esp, 4
loc_7cbb13:
add ebx, 4
dec ebp
jne short loc_7cbad7
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
