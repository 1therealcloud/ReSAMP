.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CAESmoothFadeThread7ServiceEv:near
extern __imp__Sleep@4:byte
public _ZN19CAESmoothFadeThread14SmoothFadeProcEPv
public loc_4eeea6
public loc_4eeebc
.text segment byte public use32 'CODE'
_ZN19CAESmoothFadeThread14SmoothFadeProcEPv:
push esi
mov esi, dword ptr [esp + 8]
mov al, byte ptr [esi + 0809h]
test al, al
je short loc_4eeebc
push edi
mov edi, dword ptr ds:[__imp__Sleep@4]
loc_4eeea6:
mov ecx, esi
call near ptr _ZN19CAESmoothFadeThread7ServiceEv
push 1
call edi
mov al, byte ptr [esi + 0809h]
test al, al
jne short loc_4eeea6
pop edi
loc_4eeebc:
xor eax, eax
pop esi
ret
.text ends
end
