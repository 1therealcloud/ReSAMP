.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN7CReplay13GoToNextBlockEv:near
extern _ZN7CReplay4ModeE:byte
extern _ZN7CReplay6RecordE:byte
extern unk_97fb74:byte
public _ZN7CReplay16RecordPedDeletedEP4CPed
public loc_45ec3d
public loc_45ec8b
.text segment byte public use32 'CODE'
_ZN7CReplay16RecordPedDeletedEP4CPed:
mov al, byte ptr ds:[_ZN7CReplay4ModeE]
test al, al
jne short loc_45ec8b
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
add eax, 4
cmp eax, 018690h
jbe short loc_45ec3d
call near ptr _ZN7CReplay13GoToNextBlockEv
loc_45ec3d:
mov edx, dword ptr ds:[_ZN7CReplay6RecordE]
mov ecx, dword ptr ds:[unk_97fb74]
mov byte ptr [edx + ecx*1], 0Eh
mov eax, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
push esi
lea esi, [edx + ecx*1]
mov edx, dword ptr [eax]
mov ecx, dword ptr [esp + 8]
sub ecx, edx
mov eax, 041EE7CA7h
imul ecx
sar edx, 9
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
mov word ptr [esi + 2], dx
mov eax, dword ptr ds:[_ZN7CReplay6RecordE]
mov edx, dword ptr ds:[unk_97fb74]
add eax, 4
mov dword ptr ds:[_ZN7CReplay6RecordE], eax
mov byte ptr [eax + edx*1], 0
pop esi
loc_45ec8b:
ret
db 090h,090h,090h,090h
.text ends
end
