.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools25ms_pPtrNodeSingleLinkPoolE:byte
public _ZN18CPtrListSingleLink5FlushEv
public loc_552410
public loc_552423
public loc_552427
public loc_552436
public loc_55243b
public loc_55245b
public loc_552461
.text segment byte public use32 'CODE'
_ZN18CPtrListSingleLink5FlushEv:
push ebx
mov ebx, dword ptr [ecx]
test ebx, ebx
je short loc_552461
push esi
push edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_552410:
mov edx, dword ptr [ecx]
mov eax, ebx
cmp edx, eax
lea edi, [ebx + 4]
mov ebx, dword ptr [edi]
jne short loc_552423
mov edx, ebx
mov dword ptr [ecx], edx
jmp short loc_55243b
loc_552423:
test edx, edx
je short loc_55243b
loc_552427:
mov esi, dword ptr [edx + 4]
cmp esi, eax
je short loc_552436
mov edx, esi
test edx, edx
jne short loc_552427
jmp short loc_55243b
loc_552436:
mov esi, dword ptr [edi]
mov dword ptr [edx + 4], esi
loc_55243b:
mov edx, dword ptr ds:[_ZN6CPools25ms_pPtrNodeSingleLinkPoolE]
mov edi, dword ptr [edx]
mov esi, edx
mov edx, dword ptr [edx + 4]
sub eax, edi
sar eax, 3
or byte ptr [edx + eax*1], 080h
add edx, eax
cmp eax, dword ptr [esi + 0Ch]
jge short loc_55245b
mov dword ptr [esi + 0Ch], eax
loc_55245b:
test ebx, ebx
jne short loc_552410
pop edi
pop esi
loc_552461:
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
