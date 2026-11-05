.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern __ftol2:near
extern unk_858628:byte
public _ZN16CAEStaticChannel13SynchPlaybackEv
public loc_4f109f
public loc_4f10c4
.text segment byte public use32 'CODE'
_ZN16CAEStaticChannel13SynchPlaybackEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4f10c4
mov cl, byte ptr [esi + 062h]
test cl, cl
je short loc_4f10c4
mov cl, byte ptr [esi + 038h]
test cl, cl
jne short loc_4f10c4
mov cl, byte ptr [esi + 061h]
test cl, cl
push ebx
je short loc_4f109f
mov ecx, dword ptr [eax]
push 0FFFFD8F0h
push eax
call dword ptr [ecx + 03Ch]
mov edx, dword ptr [esi + 034h]
mov eax, dword ptr [esi + 8]
push 0
push -2
push edx
push eax
mov ecx, offset AESmoothFadeThread
call near ptr _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb
test al, al
jne short loc_4f109f
fld dword ptr [esi + 034h]
push edi
fmul dword ptr ds:[unk_858628]
mov edi, dword ptr [esi + 8]
mov ebx, dword ptr [edi]
call near ptr __ftol2
push eax
push edi
call dword ptr [ebx + 03Ch]
pop edi
loc_4f109f:
mov bl, byte ptr [esi + 044h]
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
xor edx, edx
test bl, bl
setne dl
push edx
push 0
push 0
push eax
call dword ptr [ecx + 030h]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 070h], eax
mov byte ptr [esi + 062h], 0
pop ebx
loc_4f10c4:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
