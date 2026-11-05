.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh
public loc_4efce3
public loc_4efd0c
public loc_4efd1c
.text segment byte public use32 'CODE'
_ZN15CAESoundManager30CancelSoundsOwnedByAudioEntityEP14CAEAudioEntityh:
push ecx
push esi
push edi
lea esi, [ecx + 0Ch]
mov dword ptr [esp + 8], 012Ch
mov edi, 1
loc_4efce3:
cmp word ptr [esi + 050h], 0
je short loc_4efd1c
mov eax, dword ptr [esp + 010h]
cmp dword ptr [esi - 4], eax
jne short loc_4efd1c
mov al, byte ptr [esp + 014h]
test al, al
mov ecx, dword ptr [esi]
mov word ptr [esi + 060h], di
je short loc_4efd0c
and byte ptr [esi + 04Eh], 0FBh
mov dword ptr [esi - 4], 0
loc_4efd0c:
test ecx, ecx
je short loc_4efd1c
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4efd1c:
mov eax, dword ptr [esp + 8]
add esi, 074h
dec eax
mov dword ptr [esp + 8], eax
jne short loc_4efce3
pop edi
pop esi
pop ecx
ret 8
.text ends
end
