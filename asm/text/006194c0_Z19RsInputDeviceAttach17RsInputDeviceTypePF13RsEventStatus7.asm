.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c1705c:byte
extern unk_c17060:byte
extern unk_c17068:byte
extern unk_c1706c:byte
extern unk_c17074:byte
extern unk_c17078:byte
public _Z19RsInputDeviceAttach17RsInputDeviceTypePF13RsEventStatus7RsEventPvE
public loc_6194d2
public loc_6194e6
public loc_6194fb
.text segment byte public use32 'CODE'
_Z19RsInputDeviceAttach17RsInputDeviceTypePF13RsEventStatus7RsEventPvE:
mov eax, dword ptr [esp + 4]
sub eax, 0
je short loc_6194fb
dec eax
je short loc_6194e6
dec eax
je short loc_6194d2
xor eax, eax
ret
loc_6194d2:
mov eax, dword ptr [esp + 8]
mov dword ptr ds:[unk_c17078], eax
mov eax, 1
mov dword ptr ds:[unk_c17074], eax
ret
loc_6194e6:
mov ecx, dword ptr [esp + 8]
mov eax, 1
mov dword ptr ds:[unk_c1706c], ecx
mov dword ptr ds:[unk_c17068], eax
ret
loc_6194fb:
mov edx, dword ptr [esp + 8]
mov eax, 1
mov dword ptr ds:[unk_c17060], edx
mov dword ptr ds:[unk_c1705c], eax
ret
.text ends
end
