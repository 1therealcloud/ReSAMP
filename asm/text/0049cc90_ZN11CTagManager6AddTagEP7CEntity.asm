.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTagManager10ms_numTagsE:byte
extern _ZN11CTagManager10ms_tagDescE:byte
extern unk_a9a8c4:byte
public _ZN11CTagManager6AddTagEP7CEntity
.text segment byte public use32 'CODE'
_ZN11CTagManager6AddTagEP7CEntity:
mov eax, dword ptr ds:[_ZN11CTagManager10ms_numTagsE]
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax*8 + _ZN11CTagManager10ms_tagDescE], ecx
mov byte ptr [eax*8 + unk_a9a8c4], 0
inc eax
mov dword ptr ds:[_ZN11CTagManager10ms_numTagsE], eax
ret
db 090h
.text ends
end
