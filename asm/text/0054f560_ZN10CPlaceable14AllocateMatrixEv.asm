.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable12RemoveMatrixEv:near
extern _ZN15CMatrixLinkList10AddToList1Ev:near
extern gMatrixList:byte
extern unk_b742d8:byte
extern unk_b74328:byte
extern unk_b74428:byte
extern unk_b7442c:byte
public _ZN10CPlaceable14AllocateMatrixEv
public loc_54f5ae
public loc_54f5cb
.text segment byte public use32 'CODE'
_ZN10CPlaceable14AllocateMatrixEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_54f5cb
mov eax, dword ptr ds:[unk_b74428]
cmp eax, offset unk_b7442c
je short loc_54f5ae
mov ecx, dword ptr [eax + 050h]
mov edx, dword ptr [eax + 04Ch]
mov dword ptr [ecx + 04Ch], edx
mov ecx, dword ptr [eax + 04Ch]
mov edx, dword ptr [eax + 050h]
mov dword ptr [ecx + 050h], edx
mov ecx, dword ptr ds:[unk_b742d8]
mov dword ptr [eax + 050h], ecx
mov edx, dword ptr ds:[unk_b742d8]
mov dword ptr [edx + 04Ch], eax
mov dword ptr [eax + 04Ch], offset gMatrixList
mov dword ptr ds:[unk_b742d8], eax
mov dword ptr [eax + 048h], esi
mov dword ptr [esi + 014h], eax
pop esi
ret
loc_54f5ae:
mov eax, dword ptr ds:[unk_b74328]
mov ecx, dword ptr [eax + 048h]
call near ptr _ZN10CPlaceable12RemoveMatrixEv
mov ecx, offset gMatrixList
call near ptr _ZN15CMatrixLinkList10AddToList1Ev
mov dword ptr [eax + 048h], esi
mov dword ptr [esi + 014h], eax
loc_54f5cb:
pop esi
ret
db 090h,090h,090h
.text ends
end
