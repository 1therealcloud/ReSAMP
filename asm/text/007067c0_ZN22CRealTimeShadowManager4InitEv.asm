.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CShadowCamera18MakeGradientRasterEv:near
extern _ZN13CShadowCamera6CreateEi:near
extern _ZN15CRealTimeShadow6CreateEibib:near
extern _Znwj:near
public _ZN22CRealTimeShadowManager4InitEv
public loc_7067d6
public loc_70680d
public loc_70680f
public loc_706846
.text segment byte public use32 'CODE'
_ZN22CRealTimeShadowManager4InitEv:
push ebx
push edi
mov edi, ecx
mov al, byte ptr [edi]
xor ebx, ebx
db 03Ah,0C3h ; cmp al, bl
jne short loc_706846
push ebp
push esi
lea esi, [edi + 4]
mov ebp, 010h
loc_7067d6:
push 04Ch
call near ptr _Znwj
add esp, 4
cmp eax, ebx
je short loc_70680d
mov dword ptr [eax + 8], ebx
mov dword ptr [eax + 0Ch], ebx
mov dword ptr [eax + 014h], ebx
mov dword ptr [eax + 018h], ebx
mov dword ptr [eax], ebx
mov dword ptr [eax + 024h], 0FFFFFFFFh
mov dword ptr [eax + 028h], ebx
mov dword ptr [eax + 01Ch], ebx
mov byte ptr [eax + 010h], bl
mov byte ptr [eax + 020h], bl
mov byte ptr [eax + 4], bl
mov byte ptr [eax + 5], bl
jmp short loc_70680f
loc_70680d:
xor eax, eax
loc_70680f:
push 1
push 4
push 1
mov ecx, eax
mov dword ptr [esi], eax
call near ptr _ZN15CRealTimeShadow6CreateEibib
add esi, 4
dec ebp
jne short loc_7067d6
push 6
lea ecx, [edi + 044h]
call near ptr _ZN13CShadowCamera6CreateEi
lea esi, [edi + 04Ch]
push 6
mov ecx, esi
call near ptr _ZN13CShadowCamera6CreateEi
mov ecx, esi
call near ptr _ZN13CShadowCamera18MakeGradientRasterEv
pop esi
mov byte ptr [edi], 1
pop ebp
loc_706846:
pop edi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
