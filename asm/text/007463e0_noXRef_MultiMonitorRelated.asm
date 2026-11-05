.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern GcurSelVM:byte
extern _Z14RsEventHandler7RsEventPv:near
extern multiMonitor_?:byte
extern uiAdapter:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c17054:byte
extern unk_c920e8:byte
public noXRef_MultiMonitorRelated
public loc_74642d
.text segment byte public use32 'CODE'
noXRef_MultiMonitorRelated:
sub esp, 010h
push esi
xor esi, esi
push esi
push 016h
mov dword ptr ds:[unk_c920e8], esi
call near ptr _Z14RsEventHandler7RsEventPv
mov eax, dword ptr [esp + 020h]
mov edx, dword ptr ds:[unk_c17054]
mov ecx, dword ptr [esp + 024h]
mov dword ptr ds:[uiAdapter], eax
mov eax, dword ptr [edx]
push eax
push 015h
mov dword ptr ds:[GcurSelVM], ecx
mov dword ptr ds:[multiMonitor_?], 1
call near ptr _Z14RsEventHandler7RsEventPv
add esp, 010h
test eax, eax
jne short loc_74642d
pop esi
add esp, 010h
ret
loc_74642d:
mov ecx, dword ptr ds:[unk_c17044]
mov edx, dword ptr ds:[unk_c17048]
lea eax, [esp + 4]
push eax
push esi
mov dword ptr ds:[unk_c920e8], 1
mov dword ptr ds:[multiMonitor_?], esi
mov dword ptr [esp + 0Ch], esi
mov dword ptr [esp + 010h], esi
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
call near ptr _Z14RsEventHandler7RsEventPv
add esp, 8
mov eax, 1
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
