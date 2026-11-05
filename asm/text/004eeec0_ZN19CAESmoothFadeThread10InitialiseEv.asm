.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CAESmoothFadeThread14SmoothFadeProcEPv:near
extern __imp__CreateThread@24:byte
extern __imp__SetThreadPriority@8:byte
public _ZN19CAESmoothFadeThread10InitialiseEv
public loc_4eeed0
public loc_4eef01
.text segment byte public use32 'CODE'
_ZN19CAESmoothFadeThread10InitialiseEv:
push ebx
push esi
mov esi, ecx
lea eax, [esi + 8]
mov ecx, 040h
xor ebx, ebx
mov edi, edi
loc_4eeed0:
mov dword ptr [eax + 018h], ebx
mov dword ptr [eax], ebx
add eax, 020h
dec ecx
jne short loc_4eeed0
lea eax, [esi + 4]
push eax
push 4
push esi
push offset _ZN19CAESmoothFadeThread14SmoothFadeProcEPv
push ebx
push ebx
call dword ptr ds:[__imp__CreateThread@24]
cmp eax, -1
mov dword ptr [esi], eax
jne short loc_4eef01
mov byte ptr [esi + 0808h], bl
pop esi
xor al, al
pop ebx
ret
loc_4eef01:
push ebx
push eax
call dword ptr ds:[__imp__SetThreadPriority@8]
mov al, 1
mov byte ptr [esi + 0814h], bl
mov byte ptr [esi + 0808h], al
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
