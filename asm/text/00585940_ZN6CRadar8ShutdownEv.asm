.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar16RadarBlipSpritesE:byte
extern _ZN6CRadar19RemoveRadarSectionsEv:near
extern _ZN9CSprite2d6DeleteEv:near
extern unk_baa350:byte
public _ZN6CRadar8ShutdownEv
public loc_585946
.text segment byte public use32 'CODE'
_ZN6CRadar8ShutdownEv:
push esi
mov esi, offset _ZN6CRadar16RadarBlipSpritesE
loc_585946:
mov ecx, esi
call near ptr _ZN9CSprite2d6DeleteEv
add esi, 4
cmp esi, offset unk_baa350
jl short loc_585946
pop esi
jmp near ptr _ZN6CRadar19RemoveRadarSectionsEv
db 090h,090h
.text ends
end
