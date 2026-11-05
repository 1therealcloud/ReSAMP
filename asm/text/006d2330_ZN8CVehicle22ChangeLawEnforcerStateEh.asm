.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CCarCtrl18NumLawEnforcerCarsE:byte
public _ZN8CVehicle22ChangeLawEnforcerStateEh
public loc_6d2353
public loc_6d2365
.text segment byte public use32 'CODE'
_ZN8CVehicle22ChangeLawEnforcerStateEh:
mov al, byte ptr [esp + 4]
test al, al
mov al, byte ptr [ecx + 0428h]
je short loc_6d2353
test al, 1
jne short loc_6d2365
or al, 1
mov byte ptr [ecx + 0428h], al
inc dword ptr ds:[_ZN8CCarCtrl18NumLawEnforcerCarsE]
ret 4
loc_6d2353:
test al, 1
je short loc_6d2365
and al, 0FEh
mov byte ptr [ecx + 0428h], al
dec dword ptr ds:[_ZN8CCarCtrl18NumLawEnforcerCarsE]
loc_6d2365:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
