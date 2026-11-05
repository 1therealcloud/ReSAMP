.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay19MarkEverythingAsNewEv:near
extern _ZN7CReplay6RecordE:byte
extern _ZN7CReplay7BuffersE:byte
extern unk_97fb74:byte
extern unk_97fb78:byte
extern unk_97fb7c:byte
public _ZN7CReplay13GoToNextBlockEv
public loc_45e2ca
.text segment byte public use32 'CODE'
_ZN7CReplay13GoToNextBlockEv:
mov eax, dword ptr ds:[unk_97fb74]
mov ecx, dword ptr ds:[_ZN7CReplay6RecordE]
mov byte ptr [ecx + eax*1], 0
movzx eax, byte ptr ds:[unk_97fb78]
mov byte ptr [eax + unk_97fb7c], 1
inc eax
and eax, 080000007h
jns short loc_45e2ca
dec eax
or eax, 0FFFFFFF8h
inc eax
loc_45e2ca:
mov byte ptr ds:[unk_97fb78], al
movzx eax, al
mov byte ptr [eax + unk_97fb7c], 2
imul eax, eax, 0186A0h
add eax, offset _ZN7CReplay7BuffersE
mov dword ptr ds:[unk_97fb74], eax
mov dword ptr ds:[_ZN7CReplay6RecordE], 0
mov byte ptr [eax], 0
jmp near ptr _ZN7CReplay19MarkEverythingAsNewEv
db 090h,090h,090h,090h,090h
.text ends
end
