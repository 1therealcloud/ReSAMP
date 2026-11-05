.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN15CAESoundManager43CancelSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity
public loc_4efba0
public loc_4efbdd
.text segment byte public use32 'CODE'
_ZN15CAESoundManager43CancelSoundsOfThisEventPlayingForThisEntityEsP14CAEAudioEntity:
push ecx
push esi
lea esi, [ecx + 0Ch]
mov dword ptr [esp + 4], 012Ch
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4efba0:
cmp word ptr [esi + 050h], 0
je short loc_4efbdd
movsx eax, word ptr [esp + 0Ch]
cmp dword ptr [esi + 4], eax
jne short loc_4efbdd
mov ecx, dword ptr [esp + 010h]
cmp dword ptr [esi - 4], ecx
jne short loc_4efbdd
mov ecx, dword ptr [esi]
and byte ptr [esi + 04Eh], 0FBh
test ecx, ecx
mov word ptr [esi + 060h], 1
mov dword ptr [esi - 4], 0
je short loc_4efbdd
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4efbdd:
mov eax, dword ptr [esp + 4]
add esi, 074h
dec eax
mov dword ptr [esp + 4], eax
jne short loc_4efba0
pop esi
pop ecx
ret 8
.text ends
end
