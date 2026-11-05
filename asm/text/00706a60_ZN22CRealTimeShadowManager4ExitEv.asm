.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CShadowCamera7DestroyEv:near
extern _ZN15CRealTimeShadowD2Ev:near
extern _ZdlPv:near
public _ZN22CRealTimeShadowManager4ExitEv
public loc_706a74
public loc_706a8a
public loc_706aad
.text segment byte public use32 'CODE'
_ZN22CRealTimeShadowManager4ExitEv:
push ebp
mov ebp, ecx
cmp byte ptr [ebp], 0
je short loc_706aad
push ebx
push esi
push edi
lea esi, [ebp + 4]
mov ebx, 010h
loc_706a74:
mov edi, dword ptr [esi]
test edi, edi
je short loc_706a8a
mov ecx, edi
call near ptr _ZN15CRealTimeShadowD2Ev
push edi
call near ptr _ZdlPv
add esp, 4
loc_706a8a:
mov dword ptr [esi], 0
add esi, 4
dec ebx
jne short loc_706a74
lea ecx, [ebp + 044h]
call near ptr _ZN13CShadowCamera7DestroyEv
lea ecx, [ebp + 04Ch]
call near ptr _ZN13CShadowCamera7DestroyEv
pop edi
pop esi
mov byte ptr [ebp], 0
pop ebx
loc_706aad:
pop ebp
ret
db 090h
.text ends
end
