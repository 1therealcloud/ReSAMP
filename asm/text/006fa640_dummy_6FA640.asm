.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_6FA640
public loc_6fa656
public loc_6fa65c
public loc_6fa662
.text segment byte public use32 'CODE'
dummy_6FA640:
mov eax, dword ptr [esp + 4]
and eax, 3
dec eax
je short loc_6fa662
dec eax
je short loc_6fa65c
dec eax
je short loc_6fa656
mov eax, 4
ret
loc_6fa656:
mov eax, 3
ret
loc_6fa65c:
mov eax, 2
ret
loc_6fa662:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
