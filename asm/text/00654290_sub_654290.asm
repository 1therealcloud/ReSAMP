.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public sub_654290
public loc_6542a4
.text segment byte public use32 'CODE'
sub_654290:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
push edi
lea edi, [esi + 01Ch]
je short loc_6542a4
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_6542a4:
mov ecx, dword ptr [esp + 0Ch]
push edi
mov dword ptr [edi], ecx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
mov al, byte ptr [esi + 0Eh]
mov cl, byte ptr [esp + 010h]
mov dl, byte ptr [esi + 0Dh]
xor al, cl
mov cl, byte ptr [esi + 0Eh]
and al, 0Fh
xor cl, al
mov byte ptr [esi + 0Eh], cl
mov ecx, dword ptr [esi + 020h]
or dl, 2
mov byte ptr [esi + 0Dh], dl
pop edi
mov dword ptr [ecx], 0
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
